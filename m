From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Thu, 17 Oct 2024 19:56:07 +0000
Message-ID: <344216.c2420408489@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2420408489
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil @roberth what do you think about this. I have this  questions still in mind:

- [ ] Should `<name>` be configured via parameter  `name` ? Because in the linked Issue everyone seemed convince that it shouldn't but it seems fine if i look at this implementation? (some alternatives: `label`,`keyName` `s`, `keys`, `descriptor` ....
- [ ] Should `defaultTypeMerge` return early? (see https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2419681449)
- [ ] Is it required that the functor still needs `wrapped`? (Because that means we need both `payload` and `wrapped`, which seems is a new case that never happened before?)
