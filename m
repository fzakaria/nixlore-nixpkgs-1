From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pydantic_1: 1.10.16 -> 1.10.18
Date: Mon, 02 Sep 2024 01:08:25 +0000
Message-ID: <338896.c2323592284@nixpkgs.nixlore.dev>
In-Reply-To: <338896@nixpkgs.nixlore.dev>
References: <338896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338896#issuecomment-2323592284
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From memory: This broke aws-sam-translator, because of API changes in a fcking patch version update, and they decided not to follow them. Hence, I stopped updating pydantic_1.

https://github.com/aws/serverless-application-model/issues/3617
