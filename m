From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-09-21
Date: Sat, 28 Sep 2024 02:24:47 +0000
Message-ID: <343421.c2380359053@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421#issuecomment-2380359053
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`protobuf_28` breaks cross compilation,  can be fixed by fetching https://github.com/protocolbuffers/protobuf/pull/17888

Edit: implemented an alternative/cleaner fix in https://github.com/NixOS/nixpkgs/pull/344994
