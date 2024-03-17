From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.6.0.1 -> 1.7.0.1
Date: Sun, 17 Mar 2024 11:34:37 +0000
Message-ID: <296599.c2002421445@nixpkgs.nixlore.dev>
In-Reply-To: <296599@nixpkgs.nixlore.dev>
References: <296599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296599#issuecomment-2002421445
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
      (distrobox.overrideAttrs (finalAttrs: previousAttrs: {
        version = "1.7.0.1";
        src = fetchFromGitHub {
          owner = "89luca89";
          repo = "distrobox";
          rev = finalAttrs.version;
          hash = "sha256-mIVMy09VO8l6/wzlVUhXCq2de8xSwFU1eXMBl9S6uWU=";
        };
        patches = [];
      }))
```

work well
