From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc-reveng: init at 3.0.6
Date: Wed, 25 Feb 2026 21:50:48 +0000
Message-ID: <375220.c3962309101@nixpkgs.nixlore.dev>
In-Reply-To: <375220@nixpkgs.nixlore.dev>
References: <375220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375220#issuecomment-3962309101
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying the contents of already-published, versioned release?
That’s _incredibly_ annoying :/

Thank you @n8henrie for comparing against an older copy <3

Seems like upstream just replaced a build in the `bin` directory. Since we’re building from source and don’t care about the provided builds, we should probably `rm bin` in `postFetch`. That way the hash will remain the same unless the actual source is changed.
