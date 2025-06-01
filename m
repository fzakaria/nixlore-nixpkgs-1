From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 3.1.0 -> 3.4.1
Date: Sun, 01 Jun 2025 06:32:45 +0000
Message-ID: <412782.c2926663541@nixpkgs.nixlore.dev>
In-Reply-To: <412782@nixpkgs.nixlore.dev>
References: <412782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412782#issuecomment-2926663541
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As prometheus upstream added a test case for the issue (see https://github.com/prometheus/prometheus/pull/16623), we don't need to add our own integration test. Additionally, taking one build slot for that long without doing actual work is IMHO not an efficient use of our build infrastructure.
