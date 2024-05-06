From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apgdiff: seems to have wrong version (should be 2.7.0, reports 2.4.1-SNAPSHOT)
Date: Mon, 06 May 2024 08:35:08 +0000
Message-ID: <309487.c2095457408@nixpkgs.nixlore.dev>
In-Reply-To: <309487@nixpkgs.nixlore.dev>
References: <309487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309487#issuecomment-2095457408
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I built it from source with Apache Ant. It was easy to build after incorporating the patch from https://github.com/fordfrog/apgdiff/pull/296/files. Indeed, the resulting jar has an old version string baked in for some reason.
