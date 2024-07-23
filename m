From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add `extraExtensions` argument
Date: Tue, 23 Jul 2024 16:04:06 +0000
Message-ID: <313420.c2245647364@nixpkgs.nixlore.dev>
In-Reply-To: <313420@nixpkgs.nixlore.dev>
References: <313420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313420#issuecomment-2245647364
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I don't think so, sorry.

This may be necessary for stuff like Python where it's relevant which python exactly is used, but here extensions don't even need pass, I only see it used in nativeCheckInputs for some Python stuff.

Not sure if the other pass maintainers agree though.
