From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: no way to disable speech-dispatcher dependency
Date: Tue, 16 Jun 2026 12:06:08 +0000
Message-ID: <358465.c4718536651@nixpkgs.nixlore.dev>
In-Reply-To: <358465@nixpkgs.nixlore.dev>
References: <358465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358465#issuecomment-4718536651
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
thunderbird.override {
   cfg.speechSynthesisSupport = false;
}
```

is perfectly fine to use. I don't think there is anything left to do. Closing.
