From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 7.7.5
Date: Sun, 29 Jun 2025 14:14:23 +0000
Message-ID: <420698.c3016737898@nixpkgs.nixlore.dev>
In-Reply-To: <420698@nixpkgs.nixlore.dev>
References: <420698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420698#issuecomment-3016737898
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Messages don't auto send and aren't dictated by default, there is a checkbox for both options in the preferences.

I'm not sure why it is complaining about `pip`, I will look into that.

As for `kokoro`, it is needed to open the Live Chat (as well as all the other `optional-dependencies`). I'm not sure why it downloads another `kokoro` model.
Also, speech recognition works and it will answer back (textually), but it doesn't speak it. I will have to look into this as well.
