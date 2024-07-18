From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Request to add temp throttle package and module
Date: Thu, 18 Jul 2024 15:57:50 +0000
Message-ID: <328210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328210
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retrying again with pull request  #307074

## Description of changes

I am the author of temp-throttle. This is a request to add package. Service module also coming- I wanted to test pull request of package first.

It is a Linux shell script for throttling system CPU frequency based on a desired maximum temperature. Prevent system overheating due to bad thermal/fan drivers, or passive cooling, or broken fans.

- Homepage https://github.com/Sepero/temp-throttle
- Great Reviews http://seperohacker.blogspot.com/2012/10/linux-keep-your-cpu-cool-with-frequency.html

## Things done

It is written entirely in Bash and GNU utils. Compatible with all architectures of Linux. Linux only.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/328210
base-commit: ab294b56c9cf54283448d218dfa8b153d5a2efb3
