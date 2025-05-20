From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jxscout: init at 0.8.2
Date: Tue, 20 May 2025 06:32:10 +0000
Message-ID: <403921.c2893120580@nixpkgs.nixlore.dev>
In-Reply-To: <403921@nixpkgs.nixlore.dev>
References: <403921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403921#issuecomment-2893120580
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that `npm`, `prettier` and `bun` should be provided by `jxscout` to skip their installation during runtime.
