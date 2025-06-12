From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cromite: drop
Date: Thu, 12 Jun 2025 19:34:27 +0000
Message-ID: <413020.c2967954697@nixpkgs.nixlore.dev>
In-Reply-To: <413020@nixpkgs.nixlore.dev>
References: <413020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413020#issuecomment-2967954697
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wish we could have a notice for users that packages might be dropped so they can sign up to be maintainers. Something that is merged in advance

We can already do that with some `meta` abuse, something like:
```nix
meta.knownVulnerabilities = [
  ''
  Cromite is unmaintained in nixpkgs and will not receive any security-critical updates.
  
  Feel free to start maintaining this package if you want to keep using this browser
  vulnerability-free and if you are willing to donate some of your free time to nixpkgs.
  ''
];
```

> I'm going to make what will likely be an unpopular decision

[I think it'll be fine...](https://github.com/search?q=language%3Anix%20%2F%3Ccromite%3E%2F&type=code) (no hate to uazo I think it's very admirable to maintain a chromium fork with such consistency)
