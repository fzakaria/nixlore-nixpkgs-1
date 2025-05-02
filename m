From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-secrets: 4.6.3 -> 4.6.4
Date: Fri, 02 May 2025 19:36:04 +0000
Message-ID: <403665.c2847962914@nixpkgs.nixlore.dev>
In-Reply-To: <403665@nixpkgs.nixlore.dev>
References: <403665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403665#issuecomment-2847962914
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm. Smoke tested with the following.

```nix
wrapHelm kubernetes-helm {
  plugins = [
    kubernetes-helmPlugins.helm-secrets
  ];
}
```
