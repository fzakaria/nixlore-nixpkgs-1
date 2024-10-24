From: "sunng87" <sunng87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build clojure on ubuntu 20.04
Date: Thu, 24 Oct 2024 17:38:42 +0000
Message-ID: <347362.c2435942101@nixpkgs.nixlore.dev>
In-Reply-To: <347362@nixpkgs.nixlore.dev>
References: <347362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347362#issuecomment-2435942101
X-GitHub-Login: sunng87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it turns out I use nixVersion set to nixFlakes which is a setting out of date. Corrected it and it's fine.
