From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Home Assistant Custom Component Errata
Date: Wed, 06 Dec 2023 02:38:04 +0000
Message-ID: <269940.c1841991500@nixpkgs.nixlore.dev>
In-Reply-To: <269940@nixpkgs.nixlore.dev>
References: <269940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269940#issuecomment-1841991500
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, according to a smol script among 955 domains there are only two repositories that are present among two different owners.

```
955 domains
midea-ac-py ['andersonshatch', 'mill1000']
hon ['Andre0512', 'gvigroux']
```

For midea-ac-py one is inactive, the other is a fork.
For hon, there are indeed two competing integrations.
- https://github.com/gvigroux/hon/tree/master/custom_components/hon
- https://github.com/Andre0512/hon/tree/main/custom_components/hon

Maybe we don't need to be overzealous here.

---

My current thought is: Attribute name should be the domain name normalized according to [PEP503](https://peps.python.org/pep-0503/#normalized-names).
