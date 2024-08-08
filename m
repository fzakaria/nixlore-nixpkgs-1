From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Thu, 08 Aug 2024 15:14:07 +0000
Message-ID: <333236.c2276077002@nixpkgs.nixlore.dev>
In-Reply-To: <333236@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#issuecomment-2276077002
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#333211 has an example of doing this manually and the reviewer mistakenly thinking the tests are incorrect, in that they will not be rebuilt in the future.

This was not an advantage I anticipated, but it would simplify the work of reviewers and avoid needing a conversation about how this works.
