From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-qldb-shell: don't vendor Cargo.lock
Date: Sat, 24 May 2025 05:23:41 +0000
Message-ID: <409038.c2906449785@nixpkgs.nixlore.dev>
In-Reply-To: <409038@nixpkgs.nixlore.dev>
References: <409038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409038#issuecomment-2906449785
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @TomaSajt, I have not used QLDB for a while and have thus been neglecting this package. I will approve this for now.

But given QLDB is being deprecated I will start the process of removing these packages:
https://docs.aws.amazon.com/qldb/latest/developerguide/document-history.html
