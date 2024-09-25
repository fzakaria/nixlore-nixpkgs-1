From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Super WIP] cosmic desktop environment
Date: Wed, 25 Sep 2024 14:41:07 +0000
Message-ID: <344397.rc1775369404@nixpkgs.nixlore.dev>
In-Reply-To: <344397.patch.92520fd1c37d@nixpkgs.nixlore.dev>
References: <344397@nixpkgs.nixlore.dev> <344397.patch.92520fd1c37d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344397#discussion_r1775369404
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,157 @@
> [...]
> +# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS
> +# FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR
> +# COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER
> +# IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN
> +# CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
> +
> +# This module was originally developed independently by lilystarlight in
> +# https://github.com/lilyinstarlight/nixos-cosmic and was migrated to nixpkgs by Aleksana.

I don't really think that this is necessary, as the entire nixpkgs is [already licensed under the MIT license](https://github.com/NixOS/nixpkgs/blob/master/COPYING).

Also, I would recommend to simply add lilystarlight as a Co-author in the commits, instead of specifying it here.
