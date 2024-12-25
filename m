From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby_3_4: 3.4.0.preview2 -> 3.4.1
Date: Wed, 25 Dec 2024 10:21:06 +0000
Message-ID: <368077.c2561820326@nixpkgs.nixlore.dev>
In-Reply-To: <368077@nixpkgs.nixlore.dev>
References: <368077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368077#issuecomment-2561820326
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is not that one should or shouldn't nixpkgs-review staging. The commits are based on the wrong (staging) branch, and the proper solution would be cherry-pick the commits onto a branch based off master.
