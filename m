From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrounge-ntfs: init at 0.9
Date: Sat, 17 Feb 2024 12:09:39 +0000
Message-ID: <288039.r1886555652@nixpkgs.nixlore.dev>
In-Reply-To: <288039@nixpkgs.nixlore.dev>
References: <288039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288039#pullrequestreview-1886555652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can remove auotreconfHook as there is a configure script.

darwin doesn't build but if you patch with the diff below it will. [editing] can't paste diff in a text box .. attached in comment below.
