From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: set default_both_libraries for meson in makeStaticLibrary
Date: Sat, 02 Nov 2024 13:55:08 +0000
Message-ID: <352934.c2452997839@nixpkgs.nixlore.dev>
In-Reply-To: <352934@nixpkgs.nixlore.dev>
References: <352934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352934#issuecomment-2452997839
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it fixes _something_ even, something not currently in Nixpkgs, that's fine. A documented test case is nice to have, but not mandatory.
> 
> Does this fix something, currently?

Yes, the default value is ' shared' so this change supplements the existing `default_library=static` flag.
