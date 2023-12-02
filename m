From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jiten
Date: Sat, 02 Dec 2023 07:21:59 +0000
Message-ID: <271600.c1837071564@nixpkgs.nixlore.dev>
In-Reply-To: <271600@nixpkgs.nixlore.dev>
References: <271600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271600#issuecomment-1837071564
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was pointed out to me elsewhere that since jiten is non-free, Hydra doesn't run the tests for it; that's probably how this happened

I'm not a Python expert but the error message suggests to me that one of the libraries used by the test has changed its API
