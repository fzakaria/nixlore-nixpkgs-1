From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo: add isc and bsd1 license and remove sudo license
Date: Tue, 02 Jan 2024 22:34:27 +0000
Message-ID: <278356.c1874646391@nixpkgs.nixlore.dev>
In-Reply-To: <278356@nixpkgs.nixlore.dev>
References: <278356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278356#issuecomment-1874646391
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not clear to me whether the "Sponsored in part by the Defense Advanced Research Projects Agency (DARPA) and Air Force Research Laboratory, Air Force Materiel Command, USAF, under agreement number F39502-99-1-0512." part of sudo's license needs to be reproduced in derivative works. If we consider it's part of the "permission notice", then that makes sudo's license an ISC derivative but not strictly speaking ISC. The author does seem to consider it part of the license text, at the very least, since it was reproduced on the Sudo License webpage.

Not sure about it but keeping it is probably on the safe site, but isc should still be added as there is other parts that are licensed under it.

> I'm also not seeing any BSD-1-Clause in there, comparing https://spdx.org/licenses/BSD-1-Clause.html with all the license texts listed on https://www.sudo.ws/about/license/ . Can you clarify?

I have mistaken this as BSD-1-Clause but looking at it again it does look a bit different than the standard BSD-1-Clause license not quite sure what it really is 

>Redistribution and use in source and binary forms, with or without modification, are permitted provided that neither the name of Emin Martinian nor the names of any contributors are be used to endorse or promote products derived from this software without specific prior written permission.
>
>THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
