From: "gjhenrique" <gjhenrique@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add onelogin and onelogin-aws-assume-role python libraries
Date: Fri, 11 Apr 2025 17:07:21 +0000
Message-ID: <397946.c2797513228@nixpkgs.nixlore.dev>
In-Reply-To: <397946@nixpkgs.nixlore.dev>
References: <397946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397946#issuecomment-2797513228
X-GitHub-Login: gjhenrique
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> onelogin seems to be unmaintained since 2 years. For what do we need those libraries?

My company uses OneLogin as the single sign-on for services, including authenticating with AWS via SAML

This python library is their recommendation to get new short-lived AWS credentials. Even though it looks unmaintained, it's the only use AWS in the cli
