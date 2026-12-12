From: "patrikzudel" <patrikzudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Sat, 12 Dec 2026 16:26:53 +0000
Message-ID: <299773.c7655544753@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-7655544753
X-GitHub-Login: patrikzudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@patrikzudel](https://github.com/patrikzudel) please update your `chromium`. Your version is 8 weeks old now and 4 major versions behind.

Thank you for the reminder, unfortunately WebGPU still reports as disabled on https://webgpureport.org/ even after updating to `159.0.8154.58` without the overlay.
