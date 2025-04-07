From: "brosu1" <brosu1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autopsy : problem with sleuth kit JNI. Test Call failed, missing library being looked up in /tmp
Date: Mon, 07 Apr 2025 23:53:21 +0000
Message-ID: <338870.c2784882603@nixpkgs.nixlore.dev>
In-Reply-To: <338870@nixpkgs.nixlore.dev>
References: <338870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338870#issuecomment-2784882603
X-GitHub-Login: brosu1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm, adding this to my config worked for me:

```nix
environment.systemPackages = with pkgs; [
  autopsy
  sleuthkit
];
```
