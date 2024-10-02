From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Wed, 02 Oct 2024 04:08:48 +0000
Message-ID: <339197.c2387587365@nixpkgs.nixlore.dev>
In-Reply-To: <339197@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2387587365
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I update my fix commit. I guess setting `HOME` did not work so I changed the gradle args. Still builds locally. Let's see what the darwin builder is saying.
