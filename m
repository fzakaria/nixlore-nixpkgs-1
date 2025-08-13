From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Wed, 13 Aug 2025 15:11:08 +0000
Message-ID: <425555.c3184328667@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3184328667
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... OK. Well, if I include fanquake in the list of keys to verify, then the build fails, since that's what it's supposed to do. These are the keys which signed release 29:

https://github.com/user-attachments/assets/023b9bbb-f102-423a-b885-86a06646d9eb
