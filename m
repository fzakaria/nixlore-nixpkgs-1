From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: ueberzug -> ueberzugpp
Date: Sat, 24 May 2025 17:35:44 +0000
Message-ID: <410527.c2906945609@nixpkgs.nixlore.dev>
In-Reply-To: <410527@nixpkgs.nixlore.dev>
References: <410527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410527#issuecomment-2906945609
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That should be converted to an assert, telling people `withCover` simply doesn't work, and remove ueberzug. In principe, all problems that are not discovered until compile time or during usage should be reported in evaluation process.
