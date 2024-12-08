From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: adi1090x-plymouth-themes Add option to add images and append script of selected theme.
Date: Sun, 08 Dec 2024 14:59:55 +0000
Message-ID: <363245.c2526152747@nixpkgs.nixlore.dev>
In-Reply-To: <363245@nixpkgs.nixlore.dev>
References: <363245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363245#issuecomment-2526152747
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking there could be an option like
```nix
adi1090x-plymouth-themes.override.themeSettings = {
    "<theme-name-here>" = {
        images = [<list-of-image-paths-to-be-added-to-theme-folder>];
        script = ''<script-to-replace-existing-theme-script>'';
        scriptAppend = "<script-to-append-to-end-of-theme-script>";
    };
};
```
