From: "yoctocell" <yoctocell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3_20: remove
Date: Sat, 09 Nov 2024 14:48:39 +0000
Message-ID: <334067.c2466245405@nixpkgs.nixlore.dev>
In-Reply-To: <334067@nixpkgs.nixlore.dev>
References: <334067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334067#issuecomment-2466245405
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, is there any possibility to get this change reverted?  I am in the process of packaging [lark-oapi](https://github.com/larksuite/oapi-sdk-python), which unfortunately depends on protobuf3, and it seems that it is unlikely that the project maintainers will migrate to a newer protobuf version (see https://github.com/larksuite/oapi-sdk-python/issues/77; might want to translate the comments to your prefered language)
