From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Removing GHC 8.10
Date: Thu, 03 Oct 2024 21:23:04 +0000
Message-ID: <346214.c2392362776@nixpkgs.nixlore.dev>
In-Reply-To: <346214@nixpkgs.nixlore.dev>
References: <346214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346214#issuecomment-2392362776
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

elmi-to-json is library that is used by some nodejs dependecies, it's not useful by itself. We need to check which other packages would removal break. The known vulnerabilities are not that big deal because they do not have impact on security of elmi-to-json itself.
