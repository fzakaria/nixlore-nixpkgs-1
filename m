From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] omenrgb: init at rebase-16.5
Date: Wed, 16 Jul 2025 10:04:56 +0000
Message-ID: <423745.c3077858305@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745#issuecomment-3077858305
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, there are a few hp laptop specific mentions (thermal profiles and fan support) but there doesn't seem to be anything for the keyboard backlight controls specifically which this module adds. I can see how it may potentially cause issues when the afformentioned changes do make it to upstream but it shouldn't be anything more than merging a few lines.
