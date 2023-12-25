From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixosTests.sourcehut: implement proper integration testing
Date: Mon, 25 Dec 2023 15:00:49 +0000
Message-ID: <271324.c1869018207@nixpkgs.nixlore.dev>
In-Reply-To: <271324@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324#issuecomment-1869018207
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undrafting this now.

The core integrated functionality of a Git code forge has been tested, and going any deeper than this starts to uncover some non-fatal issues that must be addressed separately (e.g. API errors when querying the GraphQL endpoint directly). Additional tests for the rest of the services will be added once their correct base integration has been verified.

Additionally, the outcome of these tests seem to indicate that #138511 is no longer an issue.
