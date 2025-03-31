From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.kserve: 0.14.1 -> 0.15.0
Date: Mon, 31 Mar 2025 21:36:08 +0000
Message-ID: <394925.r2730563137@nixpkgs.nixlore.dev>
In-Reply-To: <394925@nixpkgs.nixlore.dev>
References: <394925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394925#pullrequestreview-2730563137
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`huggingface-hub = { version = "^0.26.0", extras = ["hf-transfer"], optional = true }`, new extras on optional dependency `huggingface-hub`.
