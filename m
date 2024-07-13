From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: buildComposerProject fails due to a missing plug-in
Date: Sat, 13 Jul 2024 15:06:58 +0000
Message-ID: <326835.c2226946371@nixpkgs.nixlore.dev>
In-Reply-To: <326835@nixpkgs.nixlore.dev>
References: <326835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326835#issuecomment-2226946371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`composer diagnose` said that `composer.json` but `composer validate` did not like the lack of `description`. After adding that, it appears to work.
