From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Mon, 14 Jul 2025 18:46:00 +0000
Message-ID: <424934.c3070607193@nixpkgs.nixlore.dev>
In-Reply-To: <424934@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#issuecomment-3070607193
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if an extra test is worth it for the remote write, I don't have a strong opinion but it could be moved into the other test with subtests so that it tests both scenarios, otherwise looks good to me
