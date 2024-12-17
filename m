From: "jasonkwh" <jasonkwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Tue, 17 Dec 2024 23:48:01 +0000
Message-ID: <365577.c2549918908@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2549918908
X-GitHub-Login: jasonkwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6.63 output:

```
 ~  wpctl status                                                                                                            ✔  00:47:04 
PipeWire 'pipewire-0' [1.2.6, jasonkwh@nixos, cookie:770972048]
 └─ Clients:
        34. .kwin_wayland-wrapped               [1.2.6, jasonkwh@nixos, pid:1345]
        35. WirePlumber                         [1.2.6, jasonkwh@nixos, pid:1406]
        43. WirePlumber [export]                [1.2.6, jasonkwh@nixos, pid:1406]
        66. pipewire                            [1.2.6, jasonkwh@nixos, pid:1680]
        67. libcanberra                         [1.2.6, jasonkwh@nixos, pid:1476]
        68. .xdg-desktop-portal-wrapped         [1.2.6, jasonkwh@nixos, pid:1354]
        69.                                     [1.2.6, jasonkwh@nixos, pid:1476]
        72. .plasmashell-wrapped                [1.2.6, jasonkwh@nixos, pid:1566]
        73. libcanberra                         [1.2.6, jasonkwh@nixos, pid:1566]
        74.                                     [1.2.6, jasonkwh@nixos, pid:1566]
        75. Brave input                         [1.2.6, jasonkwh@nixos, pid:2300]
        77. KDE Power Management System         [1.2.6, jasonkwh@nixos, pid:1601]
       105. wpctl                               [1.2.6, jasonkwh@nixos, pid:7785]

Audio
 ├─ Devices:
 │      44. Rembrandt Radeon High Definition Audio Controller [alsa]
 │      45. Family 17h/19h HD Audio Controller  [alsa]
 │  
 ├─ Sinks:
 │  *   52. Family 17h/19h HD Audio Controller Speaker [vol: 0.50]
 │  
 ├─ Sources:
 │      53. Family 17h/19h HD Audio Controller Headphones Stereo Microphone [vol: 1.00]
 │  *   54. Family 17h/19h HD Audio Controller Digital Microphone [vol: 1.00]
 │  
 ├─ Filters:
 │  
 └─ Streams:

Video
 ├─ Devices:
 │      55. USB2.0 HD UVC WebCam                [v4l2]
 │      56. USB2.0 HD UVC WebCam                [v4l2]
 │      57. USB2.0 HD UVC WebCam: USB2.0 HD     [libcamera]
 │  
 ├─ Sinks:
 │  
 ├─ Sources:
 │  *   70. USB2.0 HD UVC WebCam (V4L2)        
 │  
 ├─ Filters:
 │  
 └─ Streams:

Settings
 └─ Default Configured Devices:
         0. Audio/Sink    alsa_output.pci-0000_03_00.6.analog-stereo
         1. Audio/Source  alsa_input.pci-0000_03_00.6.HiFi__Mic1__source
```
