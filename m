From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Wed, 15 Nov 2023 08:02:06 +0000
Message-ID: <264433.r1731398478@nixpkgs.nixlore.dev>
In-Reply-To: <264433@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#pullrequestreview-1731398478
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a very important topic, and on the technical level this is very thoroughly covered, but I fear in the current state the addition won't alleviate confusion by far as much as it could (and should).

The main problem I see is that the change is trying to do many things at once, and that it doesn't provide enough context for the complex examples. That's generally a problem with the Nixpkgs manual: authors are often so deep into their subject that they find it hard to pick up readers from where they are. And it is work to do that.

Since now a lot of comments have piled up, instead of burdening you with change requests I propose to split out just the problem statement into a PR against the Nixpkgs manual to open a new section. Then we'll have something that can be iterated on with less hassle and merged quickly.
