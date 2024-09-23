From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apostrophe doesn't render LaTeX blocks in Preview
Date: Mon, 23 Sep 2024 00:20:00 +0000
Message-ID: <338968.c2367036949@nixpkgs.nixlore.dev>
In-Reply-To: <338968@nixpkgs.nixlore.dev>
References: <338968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338968#issuecomment-2367036949
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latex rendering is done by regex matching latex expressions and transforming them into pictures by texlive (what a strange decision). Presumably something happened after the image was generated, since the dependency should be satisfied. I was busy with other things when I last wrote this comment, and I'll check it out later today
