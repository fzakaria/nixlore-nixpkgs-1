From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: add allowUnfreeLicensePredicate to accept specific unfree licenses
Date: Thu, 23 Jan 2025 13:27:22 +0000
Message-ID: <371522.c2609808171@nixpkgs.nixlore.dev>
In-Reply-To: <371522@nixpkgs.nixlore.dev>
References: <371522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371522#issuecomment-2609808171
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't find this super compelling in nixpkgs. Isn't this something that ought to land in the code that consumes nixpkgs? `allowUnfreePredicate` is free to look at the license and run whatever code it desires.
