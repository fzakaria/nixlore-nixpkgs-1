From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: add systemd slices for related services
Date: Tue, 14 Oct 2025 12:53:18 +0000
Message-ID: <279915.c3401661494@nixpkgs.nixlore.dev>
In-Reply-To: <279915@nixpkgs.nixlore.dev>
References: <279915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279915#issuecomment-3401661494
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should Redis instances set up by NixOS modules also be placed under the slice of the service? I'd say yes.

The other option would be to perhaps group Redis instances under a common Redis slice, but this doesn't really make sense in my eyes.
