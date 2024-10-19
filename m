From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox wrapper: ability to customise autoconfig.js
Date: Sat, 19 Oct 2024 09:03:32 +0000
Message-ID: <299595.c2423705253@nixpkgs.nixlore.dev>
In-Reply-To: <299595@nixpkgs.nixlore.dev>
References: <299595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299595#issuecomment-2423705253
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are looking for:
```nix
programs.firefox.policies.Preferences = {
  "general.config.sandbox_enabled" = { Value = false; Status = "locked"; }
};
```

Check out: about:policies#documentation
