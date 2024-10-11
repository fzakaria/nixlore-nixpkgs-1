From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: disable tests on darwin
Date: Fri, 11 Oct 2024 04:58:54 +0000
Message-ID: <347769.c2406556360@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769#issuecomment-2406556360
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khaneliman Thanks for these report, it's indeed weird. How do you run darwin builds from linux and vice versa, is it just a new version of nixpkgs review, if so how does that work?

Just using remote builders to ssh build from a different machine. I tested with personal laptop and the darwin community builder. 

![image](https://github.com/user-attachments/assets/0e73c9ab-5d17-47cf-be3f-2ee81a5ece4b)
