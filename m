From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Wed, 16 Oct 2024 11:25:41 +0000
Message-ID: <335867.c2416524469@nixpkgs.nixlore.dev>
In-Reply-To: <335867@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#issuecomment-2416524469
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't seem to run this on X? How are you testing this? I am testing this on Hyprland.

Here's what I did.

```bash
WAYLAND_DISPLAY= plexamp
```

Relevant logs:
```
[274703:1016/165349.425471:ERROR:wayland_connection.cc(193)] Failed to connect to Wayland display: No such file or directory (2)
[274703:1016/165349.425500:ERROR:ozone_platform_wayland.cc(259)] Failed to initialize Wayland platform
[274703:1016/165349.425506:ERROR:env.cc(257)] The platform failed to initialize.  Exiting.
```
