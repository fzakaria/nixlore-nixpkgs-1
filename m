From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Mon, 06 Nov 2023 14:35:23 +0000
Message-ID: <265556.c1794969482@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#issuecomment-1794969482
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-marking as draft since aarch64 is failing still with the reported error.

```
machine # [    6.112239] slimserver.pl[856]: The following modules failed to load: DBI EV XML::Parser::Expat HTML::Parser JSON::XS Digest::SHA1 YAML::XS Sub::Name
```

I'm working on a more resilient change which will source and build all the perl modules ourselves, but using the exact versions upstream vendors in https://github.com/Logitech/slimserver-vendor/tree/public/8.3/CPAN
