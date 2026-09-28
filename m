From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexus: 3.70.1-02 -> 3.96.3-01, adopt
Date: Mon, 28 Sep 2026 14:05:15 +0000
Message-ID: <418246.c5871545234@nixpkgs.nixlore.dev>
In-Reply-To: <418246@nixpkgs.nixlore.dev>
References: <418246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418246#issuecomment-5871545234
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Old nexus version displays a very clear warning about the OrientDB sunset:
https://github.com/user-attachments/assets/815420d9-c438-4c65-91a0-1e529a342462

- [x] Nexus3 > 3.70.x refuses to start if an old and unmigrated OrientDB is present
- [x] New Nexus3 installations work OOTB
