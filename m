From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: propagate the apple sdk
Date: Mon, 07 Oct 2024 00:06:01 +0000
Message-ID: <332146.c2395662709@nixpkgs.nixlore.dev>
In-Reply-To: <332146@nixpkgs.nixlore.dev>
References: <332146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332146#issuecomment-2395662709
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new SDK stuff is at https://github.com/NixOS/nixpkgs/pull/346043. For Go’s purpose, you’ll want to propagate the minimum SDK and deployment target like I did for Swift in https://github.com/NixOS/nixpkgs/pull/346947.
