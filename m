From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR 2.0.x not working
Date: Thu, 02 Nov 2023 10:50:36 +0000
Message-ID: <264896.c1790497533@nixpkgs.nixlore.dev>
In-Reply-To: <264896@nixpkgs.nixlore.dev>
References: <264896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264896#issuecomment-1790497533
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually have to reboot to make SteamVR work at all. Like I booted my PC a few hours ago and did a rebuild and switch without updating nixpkgs (home-manager and nixpkgs-wayland were updated) and I can't start SteamVR. `vrcompositor` fails with this error:

```
Thu Nov 02 2023 11:46:56.404337 [Info] - vrcompositor 2.0.10 startup with PID=66805, config=/home/scrumplex/.local/share/Steam/config, runtime=/home/scrumplex/.local/share/Steam/steamapps/common/SteamVR
Thu Nov 02 2023 11:46:56.404347 [Info] - VR compositor 2.0.10 (v1698775809) Mixed starting up
...
Thu Nov 02 2023 11:46:56.422317 [Info] - Events created
Thu Nov 02 2023 11:46:56.422680 [Info] - Found bad mirror window settings: 
Thu Nov 02 2023 11:46:56.422695 [Info] - Creating CHmdWindowSDL!
Thu Nov 02 2023 11:46:56.422737 [Info] - CHmdWindowSDL: Using Wayland
Thu Nov 02 2023 11:46:56.514413 [Error] - CHmdWindowSDL: Failed to initialize SDL vulkan
Thu Nov 02 2023 11:46:56.514500 [Error] - Error making window!
Thu Nov 02 2023 11:46:56.529812 [Info] - Failed to kill gpu-trace
Thu Nov 02 2023 11:46:56.529871 [Info] - Failed to initialize compositor
Thu Nov 02 2023 11:46:56.529891 [Info] - Failed to start compositor: VRInitError_Compositor_UnableToCreateDevice

```

This might be a different issue though
