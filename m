From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Wed, 19 Feb 2025 06:00:10 +0000
Message-ID: <375229.c2667581302@nixpkgs.nixlore.dev>
In-Reply-To: <375229@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#issuecomment-2667581302
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm including the udev rule already, but from my understanding you need to use `services.udev.packages` to install the rule from the package.

> Should the [udev rule](https://github.com/Lawstorant/boxflat?tab=readme-ov-file#udev-rule-installation-for-flatpak) be included? I get this message at launch stating I should add the rule. (I have no Moza equipment nor any prior setup on my machine that would support it). [Something like this would probably work](https://github.com/NixOS/nixpkgs/blob/d74a2335ac9c133d6bbec9fc98d91a77f1604c1f/pkgs/by-name/rp/rpcs3/package.nix#L134).
> 
> ![image](https://private-user-images.githubusercontent.com/37268985/414435590-79d00051-2779-4e1c-b129-a10f09aa91f6.png?jwt=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3Mzk5NDQ3MjQsIm5iZiI6MTczOTk0NDQyNCwicGF0aCI6Ii8zNzI2ODk4NS80MTQ0MzU1OTAtNzlkMDAwNTEtMjc3OS00ZTFjLWIxMjktYTEwZjA5YWE5MWY2LnBuZz9YLUFtei1BbGdvcml0aG09QVdTNC1ITUFDLVNIQTI1NiZYLUFtei1DcmVkZW50aWFsPUFLSUFWQ09EWUxTQTUzUFFLNFpBJTJGMjAyNTAyMTklMkZ1cy1lYXN0LTElMkZzMyUyRmF3czRfcmVxdWVzdCZYLUFtei1EYXRlPTIwMjUwMjE5VDA1NTM0NFomWC1BbXotRXhwaXJlcz0zMDAmWC1BbXotU2lnbmF0dXJlPWVkZmRhNDc3ODllZmZhZmE3YWVkYjBkNTk3ZjAzOTMxNWEwM2FlODk0ZWQ4MjgyOWUxZTg0OGY3NGI1YmI4NzcmWC1BbXotU2lnbmVkSGVhZGVycz1ob3N0In0.lhLDwfVvVjRJUcHqqzJ5s7ZgFFGoczgLEe3KGnfwZ4Q)
> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 375229`
> ### `x86_64-linux`
> ✅ 2 packages built:

I'm including the udev rule already, but from my understanding you need to use `services.udev.packages` to install the rule from the package.
