From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run an empty Avalonia .NET app from source using `dotnet run`
Date: Thu, 03 Jul 2025 20:58:31 +0000
Message-ID: <350147.c3033632913@nixpkgs.nixlore.dev>
In-Reply-To: <350147@nixpkgs.nixlore.dev>
References: <350147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350147#issuecomment-3033632913
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(makeDesktopItem {
          name = "rider-steam-run";
          desktopName = "Rider (FHS - Avalonia)";
          genericName = "Integrated Development Environment";
          comment = "Run Rider inside a FHS environment for .NET UI dev";
          icon = "rider";
          exec = "steam-run rider %f";
          categories = [ "Development" "IDE" ];
          startupNotify = true;
        })
```
Not the right solution but it works.
jetbrains.rider This is my workaround.



![Image](https://github.com/user-attachments/assets/18f5684d-e92f-4934-afa4-d43d26f346f5)
