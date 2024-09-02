From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: pin python3 to python311
Date: Mon, 02 Sep 2024 17:59:33 +0000
Message-ID: <338856.c2325157839@nixpkgs.nixlore.dev>
In-Reply-To: <338856@nixpkgs.nixlore.dev>
References: <338856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338856#issuecomment-2325157839
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes. Eventually buck will be removed and we'll add a note to use buck2 instead like they do in the buck repository. I don't know how compatible buck2 is with buck. So I think we should keep buck for now, but without upstream support there's little we can do in the future.
