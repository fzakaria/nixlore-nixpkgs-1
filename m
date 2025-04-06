From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: ignore dev version in update script, delaying conditionals
Date: Sun, 06 Apr 2025 05:13:01 +0000
Message-ID: <396481.c2781225291@nixpkgs.nixlore.dev>
In-Reply-To: <396481@nixpkgs.nixlore.dev>
References: <396481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396481#issuecomment-2781225291
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SigmaSquadron Apologies for updating the code again after your review. I just moved `withAll` to the top to align the conditions.
