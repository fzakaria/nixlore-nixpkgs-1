From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 02 Aug 2024 11:34:32 +0000
Message-ID: <326406.c2265168310@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#issuecomment-2265168310
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage` takes a `stdenv` argument. You can override the stdenv used by it that way. pybind11 is an example (though it probably should be updated to use `overrideSDK`).
