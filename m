From: "mmuetzel" <mmuetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave: jsonencode(...PrettyPrint...) leads to warning
Date: Thu, 18 Jan 2024 10:08:53 +0000
Message-ID: <269136.c1898173982@nixpkgs.nixlore.dev>
In-Reply-To: <269136@nixpkgs.nixlore.dev>
References: <269136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269136#issuecomment-1898173982
X-GitHub-Login: mmuetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the PrettyPrint feature of Octave to work correctly, you'd need to cherry-pick the following two PRs for RapidJSON:
https://github.com/Tencent/rapidjson/issues/909
https://github.com/Tencent/rapidjson/issues/1720
