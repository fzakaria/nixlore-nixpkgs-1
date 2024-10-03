From: "chakibchemso" <chakibchemso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Unity Hub] Unity 6 process failing to start.
Date: Thu, 03 Oct 2024 15:12:57 +0000
Message-ID: <346038.c2391679514@nixpkgs.nixlore.dev>
In-Reply-To: <346038@nixpkgs.nixlore.dev>
References: <346038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346038#issuecomment-2391679514
X-GitHub-Login: chakibchemso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- yup this does it:
```nix 
(unityhub.override { extraLibs = { ... }: [ harfbuzz ]; })
```
- i was able to launch unity 6, create a new project, build and run it.

(sorry i cant take screenshots, yet...)

![e0061337af69dd40f5410c70a63c9f11e27c6cfac491fb282832f783](https://github.com/user-attachments/assets/e707cf90-2d48-41f3-b526-85235648cf3f)
