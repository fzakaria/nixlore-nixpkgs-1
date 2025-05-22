From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Thu, 22 May 2025 17:23:01 +0000
Message-ID: <368598.c2902015779@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-2902015779
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you update this PR to use `25-ea+23`, it will be a really useful build as many JEPs (including [JEP 512](https://openjdk.org/jeps/512): Compact Source Files and Instance Main Methods) have now been integrated.

Without the `--preview` flag you can now do `java hello.java` and run the following code directly:

```
void main() {
    IO.println("Hello, World!");
}
```
It only took 30 years to make it this simple! 🤣

If you update to `25-ea+23` I promise to test this PR on darwin-aarch64 and linux-aarch64.
