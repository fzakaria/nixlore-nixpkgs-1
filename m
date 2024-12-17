From: "jasonkwh" <jasonkwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Tue, 17 Dec 2024 23:49:40 +0000
Message-ID: <365577.c2549921501@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2549921501
X-GitHub-Login: jasonkwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6.66 output:

```
 ~  wpctl status                                                                                                            ✔  00:48:55 
PipeWire 'pipewire-0' [1.2.6, jasonkwh@nixos, cookie:1955512726]
 └─ Clients:
        34. .kwin_wayland-wrapped               [1.2.6, jasonkwh@nixos, pid:1349]
        35. WirePlumber                         [1.2.6, jasonkwh@nixos, pid:1410]
        43. WirePlumber [export]                [1.2.6, jasonkwh@nixos, pid:1410]
        60. pipewire                            [1.2.6, jasonkwh@nixos, pid:1679]
        61. libcanberra                         [1.2.6, jasonkwh@nixos, pid:1479]
        62. .xdg-desktop-portal-wrapped         [1.2.6, jasonkwh@nixos, pid:1358]
        65.                                     [1.2.6, jasonkwh@nixos, pid:1479]
        66. .plasmashell-wrapped                [1.2.6, jasonkwh@nixos, pid:1563]
        67. libcanberra                         [1.2.6, jasonkwh@nixos, pid:1563]
        68.                                     [1.2.6, jasonkwh@nixos, pid:1563]
        69. wpctl                               [1.2.6, jasonkwh@nixos, pid:2234]

Audio
 ├─ Devices:
 │      44. Rembrandt Radeon High Definition Audio Controller [alsa]
 │      45. Family 17h/19h HD Audio Controller  [alsa]
 │  
 ├─ Sinks:
 │  *   52. Family 17h/19h HD Audio Controller Analog Stereo [vol: 0.40]
 │  
 ├─ Sources:
 │  
 ├─ Filters:
 │  
 └─ Streams:

Video
 ├─ Devices:
 │      53. USB2.0 HD UVC WebCam                [v4l2]
 │      54. USB2.0 HD UVC WebCam                [v4l2]
 │      59. USB2.0 HD UVC WebCam: USB2.0 HD     [libcamera]
 │  
 ├─ Sinks:
 │  
 ├─ Sources:
 │  *   63. USB2.0 HD UVC WebCam (V4L2)        
 │  
 ├─ Filters:
 │  
 └─ Streams:

Settings
 └─ Default Configured Devices:
         0. Audio/Sink    alsa_output.pci-0000_03_00.6.analog-stereo
         1. Audio/Source  alsa_input.pci-0000_03_00.6.HiFi__Mic1__source
```
