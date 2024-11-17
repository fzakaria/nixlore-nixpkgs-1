From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmctl: 9.11.3 -> 9.11.5
Date: Sun, 17 Nov 2024 05:27:46 +0000
Message-ID: <356586.c2480932364@nixpkgs.nixlore.dev>
In-Reply-To: <356586@nixpkgs.nixlore.dev>
References: <356586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356586#issuecomment-2480932364
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: MMSA-2024-00392 MMSA-2024-00388 MMSA-2024-00386 

https://mattermost.com/security-updates/

Note that this PR is for `mmctl` which is just an override of Mattermost, so will update them both. #208181 makes them the same package though this is a large set of changes and likely won't land in 24.11.

#356636 is the PR for the ESR version we are maintaining in 24.05.
