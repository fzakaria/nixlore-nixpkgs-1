From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: ventoy - `ventoy-gui` doesn't run
Date: Fri, 25 Oct 2024 00:10:29 +0000
Message-ID: <332703.c2436549802@nixpkgs.nixlore.dev>
In-Reply-To: <332703@nixpkgs.nixlore.dev>
References: <332703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332703#issuecomment-2436549802
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello @chewblacka, I had the same issues as you after installing ventoy or ventoy-full:
> 
> * No desktop file created
> * Unable to run `ventoy-gui` command, also I couldn't get any output.
> 
> 
> ```
> environment.systemPackages = with pkgs; [
>     (ventoy.override {
>       defaultGuiType = "qt5";
>       withQt5 = true;
>     })
> ];
> ```

Thanks for sharing that.
