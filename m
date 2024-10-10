From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-studio: fix wayland support
Date: Thu, 10 Oct 2024 04:20:16 +0000
Message-ID: <347494.c2403937597@nixpkgs.nixlore.dev>
In-Reply-To: <347494@nixpkgs.nixlore.dev>
References: <347494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347494#issuecomment-2403937597
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On another note: I am also getting when running from the terminal

```
sh: line 1: gsettings: command not found
sh: line 1: gsettings: command not found
```

Perhaps needs to be `glib` to be added as runtime inputs, I have some issues building the package with it, I will check later

Let's just merge this for now.
