From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala: avoid duplicating compiler args
Date: Thu, 11 Jul 2024 07:39:09 +0000
Message-ID: <301634.c2222248306@nixpkgs.nixlore.dev>
In-Reply-To: <301634@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634#issuecomment-2222248306
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you verify the test cases fail if they break? I find it hard to see whether it'll return a failure code if one of the tests in the middle fail.
