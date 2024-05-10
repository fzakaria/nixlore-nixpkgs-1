From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] Hardware enablement policies in nixpkgs
Date: Fri, 10 May 2024 03:29:36 +0000
Message-ID: <301541.c2103792761@nixpkgs.nixlore.dev>
In-Reply-To: <301541@nixpkgs.nixlore.dev>
References: <301541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301541#issuecomment-2103792761
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Kernel maintainers in nixpkgs are not super comfortable with forked kernels _inside_ of nixpkgs: @alyssais, @K900 and I prefer a hard rule "no forked kernel" even if it had permitted hardware enablement.

> * A code owner of `hardware/`, even multiples to ensure a high quality level, on par with Jovian or Asahi

Would Asahi support be included? Imo, it would be great and I would even be willing to maintain that inside of Nixpkgs. However, in Asahi's current state, their kernel is a hard requirement. Would there be exceptions to the forked kernel rule?
