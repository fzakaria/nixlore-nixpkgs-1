From: "YBeaugnon" <YBeaugnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.oslo-log: Use a hook to run stestr tests
Date: Sat, 27 Jan 2024 17:11:12 +0000
Message-ID: <284113.c1913263159@nixpkgs.nixlore.dev>
In-Reply-To: <284113@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113#issuecomment-1913263159
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit convert all the others usages to stestrCheckHook, i also marked python-glanceclient as broken, but i am not sure it should be part of this MR.
